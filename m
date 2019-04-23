From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon session crash after lock or suspend with multi-monitors
Date: Tue, 23 Apr 2019 11:37:40 +0000
Message-ID: <60082.c485766471@nixpkgs.nixlore.dev>
In-Reply-To: <60082@nixpkgs.nixlore.dev>
References: <60082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60082#issuecomment-485766471
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>assuming you're using the default gtk LightDM greeter.

correct

>Can you get a stack trace from coredumpctl

i try to get one

>or maybe something from the Xorg logs?

```
journalctl -u display-manager.service
...
-- Reboot --
Apr 23 11:18:46 ethmoid systemd[1]: Starting X11 Server...
Apr 23 11:18:46 ethmoid systemd[1]: Started X11 Server.
Apr 23 11:18:48 ethmoid lightdm[1354]: pam_unix(lightdm-greeter:session): session opened for user lightdm by (uid=0)
Apr 23 11:18:55 ethmoid lightdm[1393]: pam_unix(lightdm:session): session opened for user davidak by (uid=0)
Apr 23 11:27:02 ethmoid lightdm[2863]: pam_unix(lightdm-greeter:session): session opened for user lightdm by (uid=0)
Apr 23 11:30:42 ethmoid lightdm[2992]: pam_unix(lightdm-greeter:session): session opened for user lightdm by (uid=0)
Apr 23 11:31:54 ethmoid lightdm[1127]: session_get_is_authenticated: assertion 'session != NULL' failed
Apr 23 11:31:54 ethmoid lightdm[1127]: session_get_is_authenticated: assertion 'session != NULL' failed
Apr 23 11:32:01 ethmoid lightdm[3036]: pam_unix(lightdm:session): session opened for user davidak by (uid=0)
Apr 23 11:32:35 ethmoid lightdm[4062]: pam_unix(lightdm-greeter:session): session opened for user lightdm by (uid=0)
Apr 23 11:32:47 ethmoid lightdm[4188]: pam_unix(lightdm-greeter:session): session opened for user lightdm by (uid=0)
Apr 23 11:33:11 ethmoid lightdm[1127]: session_get_is_authenticated: assertion 'session != NULL' failed
Apr 23 11:33:11 ethmoid lightdm[1127]: session_get_is_authenticated: assertion 'session != NULL' failed
Apr 23 11:33:16 ethmoid lightdm[4232]: pam_unix(lightdm:session): session opened for user davidak by (uid=0)
Apr 23 11:35:46 ethmoid lightdm[4965]: pam_unix(lightdm-greeter:session): session opened for user lightdm by (uid=0)
Apr 23 11:35:56 ethmoid lightdm[5117]: pam_unix(lightdm-greeter:session): session opened for user lightdm by (uid=0)
Apr 23 11:36:05 ethmoid lightdm[1127]: session_get_is_authenticated: assertion 'session != NULL' failed
Apr 23 11:36:05 ethmoid lightdm[1127]: session_get_is_authenticated: assertion 'session != NULL' failed
Apr 23 11:36:09 ethmoid lightdm[5143]: pam_unix(lightdm:session): session opened for user davidak by (uid=0)
Apr 23 11:37:11 ethmoid lightdm[5630]: pam_unix(lightdm-greeter:session): session opened for user lightdm by (uid=0)
Apr 23 11:37:27 ethmoid lightdm[5712]: pam_unix(lightdm-greeter:session): session opened for user lightdm by (uid=0)
Apr 23 11:37:39 ethmoid lightdm[5756]: pam_unix(lightdm:session): session opened for user davidak by (uid=0)
Apr 23 12:07:17 ethmoid lightdm[8872]: pam_unix(lightdm-greeter:session): session opened for user lightdm by (uid=0)
Apr 23 12:07:31 ethmoid lightdm[8964]: pam_unix(lightdm-greeter:session): session opened for user lightdm by (uid=0)
Apr 23 12:07:54 ethmoid lightdm[1127]: session_get_is_authenticated: assertion 'session != NULL' failed
Apr 23 12:07:54 ethmoid lightdm[1127]: session_get_is_authenticated: assertion 'session != NULL' failed
Apr 23 12:08:05 ethmoid lightdm[8990]: pam_unix(lightdm:session): session opened for user davidak by (uid=0)
Apr 23 13:02:29 ethmoid lightdm[10693]: pam_unix(lightdm-greeter:session): session opened for user lightdm by (uid=0)
Apr 23 13:02:37 ethmoid lightdm[10849]: pam_unix(lightdm-greeter:session): session opened for user lightdm by (uid=0)
Apr 23 13:02:56 ethmoid lightdm[10875]: pam_unix(lightdm:session): session opened for user davidak by (uid=0)
```
