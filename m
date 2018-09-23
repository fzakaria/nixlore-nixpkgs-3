From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tig: fix zsh completion
Date: Sun, 23 Sep 2018 18:15:47 +0000
Message-ID: <47234.c423836149@nixpkgs.nixlore.dev>
In-Reply-To: <47234@nixpkgs.nixlore.dev>
References: <47234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47234#issuecomment-423836149
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know why I have to explicitly source this file also it is in my fpath?

```
$ echo $fpath
/home/joerg/.zsh-completions /usr/local/share/zsh/site-functions /usr/local/share/zsh/site-functions /nix/store/ia8kkrzlmqy91wc3vpzj5x2vw1hyr8dd-zsh-5.6.2/share/zsh/site-functions /nix/store/ia8kkrzlmqy91wc3vpzj5x2vw1hyr8dd-zsh-5.6.2/share/zsh/5.6.2/functions /etc/profiles/per-user/joerg/share/zsh/site-functions /etc/profiles/per-user/joerg/share/zsh/5.6.2/functions /etc/profiles/per-user/joerg/share/zsh/vendor-completions /run/current-system/sw/share/zsh/site-functions /run/current-system/sw/share/zsh/5.6.2/functions /run/current-system/sw/share/zsh/vendor-completions /nix/var/nix/profiles/default/share/zsh/site-functions /nix/var/nix/profiles/default/share/zsh/5.6.2/functions /nix/var/nix/profiles/default/share/zsh/vendor-completions /home/joerg/.nix-profile/share/zsh/site-functions /home/joerg/.nix-profile/share/zsh/5.6.2/functions /home/joerg/.nix-profile/share/zsh/vendor-completions
$ cat /home/joerg/.nix-profile/share/zsh/site-functions/_tig
```

If I do:

```
source /home/joerg/.nix-profile/share/zsh/site-functions/_tig
```

It works.
