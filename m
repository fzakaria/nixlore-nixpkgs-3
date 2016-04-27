From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce service: add noDesktop option
Date: Wed, 27 Apr 2016 22:34:28 +0000
Message-ID: <15024.c215251973@nixpkgs.nixlore.dev>
In-Reply-To: <15024@nixpkgs.nixlore.dev>
References: <15024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15024#issuecomment-215251973
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run the following two script in sequence to ensure xmonad is launched by
xfce instead of xfwm. 

`deactivate_xfce_sessions.sh` which make sure there won't be any session saved
and clear any already saved session:

```
#!/bin/sh

# Make sessions are not saved on logout.
xfconf-query --create -c xfce4-session -p /general/SaveOnExit \
  -t bool -s 'false'

# Make sure any previously saved sessions are deleted
rm -f $HOME/.cache/sessions/xfce4-session-*:0
```

`set_xmonad_as_xfce_wm.sh` which set a custom "Default" session and
make sure the session chooser is not displayed:

```
#!/bin/sh

# Make sure session name is set to `Default`.
xfconf-query --create -c xfce4-session -p /general/SessionName \
  -t string -s "Default"

# Make sure the sessions chooser is not always displayed.
xfconf-query --create -c xfce4-session -p /chooser/AlwaysDisplay \
  -t bool -s 'false'

xfconf-query --create -c xfce4-session -p /general/FailsafeSessionName \
  -t string -s "Default"

for sessionName in Default
do

  # Reset the `${sessionName}` session.
  xfconf-query -c xfce4-session -p /sessions/${sessionName} \
    -r -R

  # Create a `${sessionName}` configuration as a template for saved configurations.
  xfconf-query --create -c xfce4-session -p /sessions/${sessionName}/Client0_Command \
    -t string -s "xmonad" -a
  xfconf-query --create -c xfce4-session -p /sessions/${sessionName}/Client0_PerScreen \
    -t bool -s 'false'

  xfconf-query --create -c xfce4-session -p /sessions/${sessionName}/Client1_Command \
    -t string -s "xfsettingsd" -a
  xfconf-query --create -c xfce4-session -p /sessions/${sessionName}/Client1_PerScreen \
    -t bool -s 'false'

  xfconf-query --create -c xfce4-session -p /sessions/${sessionName}/Client2_Command \
    -t string -s "xfce4-panel" -a
  xfconf-query --create -c xfce4-session -p /sessions/${sessionName}/Client2_PerScreen \
    -t bool -s 'false'

  xfconf-query --create -c xfce4-session -p /sessions/${sessionName}/Client3_Command \
    -t string -t string -s "Thunar" -s "--daemon" -a
  xfconf-query --create -c xfce4-session -p /sessions/${sessionName}/Client3_PerScreen \
    -t bool -s 'false'

  #xfconf-query --create -c xfce4-session -p /sessions/${sessionName}/Client4_Command \
  #  -t string -s "xfdesktop" -a
  #xfconf-query --create -c xfce4-session -p /sessions/${sessionName}/Client4_PerScreen \
  #  -t bool -s 'false'

  xfconf-query --create -c xfce4-session -p /sessions/${sessionName}/Count \
    -t int -s '3'

  xfconf-query --create -c xfce4-session -p /sessions/${sessionName}/IsFailsafe \
    -t bool -s 'true'


done
```

You can see that I disabled xfdesktop (in comment). I had some trouble with it in combination
with xmonad in the 15.09 release. It was working fine in 14.xx release. I haven't tried again
with 16.03.
