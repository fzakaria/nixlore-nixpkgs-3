From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM Autologin issues after update
Date: Sun, 06 Jan 2019 19:56:35 +0000
Message-ID: <46912.c451769715@nixpkgs.nixlore.dev>
In-Reply-To: <46912@nixpkgs.nixlore.dev>
References: <46912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46912#issuecomment-451769715
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run into the same issues but with lightdm autologin. These logs look related:
```
lightdm[919]: pam_unix(lightdm-autologin:session): session opened for user nadrieril by (uid=0)
systemd[1]: Created slice system-user\x2druntime\x2ddir.slice.
systemd[1]: Created slice user-1000.slice.
systemd[1]: Started /run/user/1000 mount wrapper.
systemd-logind[837]: New session 1 of user nadrieril.
[bunch of wpa_supplicant logs...]
lightdm[919]: pam_systemd(lightdm-autologin:session): Failed to create session: Connection timed out
lightdm[919]: Failed to open CK session: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.ConsoleKit was not provided by any .service files
```
I don't understand why lightdm times out since the session seems to have been created correctly. Also apart from the issues mentioned, the graphical session works normally.
