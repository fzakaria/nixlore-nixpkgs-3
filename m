From: "jochu" <jochu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs tramp sudo does not work
Date: Tue, 29 Jul 2014 04:55:23 +0000
Message-ID: <3368.c50434494@nixpkgs.nixlore.dev>
In-Reply-To: <3368@nixpkgs.nixlore.dev>
References: <3368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3368#issuecomment-50434494
X-GitHub-Login: jochu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came across this too, it's the color codes that's throwing it off. Emacs sets the TERM=dumb when connecting via TRAMP, so I added to my /etc/bashrc.local:

``` sh
if test "$TERM" = "dumb"; then
  PS1="[\u@\h:\w]$ "
fi
```

The more robust solution is to modify the promptInit using a whitelist for the common known TERMs (xterm_,rxvt_,etc) and only applying colors there. I believe Arch Linux's default prompt takes this approach. Eg.

``` sh
programs.bash.promptInit = ''
  case "$TERM" in
    PROMPT_COLOR="1;31m"
    let $UID && PROMPT_COLOR="1;32m"
    xterm*|rxvt*|kterm|aterm|gnome*) # Others can go here.
      PS1="\n\[\033[$PROMPT_COLOR\][\u@\h:\w]\\$\[\033[0m\] "
      if test "$TERM" = "xterm"; then
        PS1="\[\033]2;\h:\u:\w\007\]$PS1"
      fi
      ;;
    *)
      PS1="[\u@\h:\w]$ "
      ;;
  esac
''
```

I too have a preference toward changing the default prompt, largely because I don't like assuming that every connecting TERM (via local app and ssh) is going to support ansi colors.
