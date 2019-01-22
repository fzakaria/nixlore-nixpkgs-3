From: "larkery" <larkery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM Autologin issues after update
Date: Tue, 22 Jan 2019 17:42:22 +0000
Message-ID: <46912.c456492837@nixpkgs.nixlore.dev>
In-Reply-To: <46912@nixpkgs.nixlore.dev>
References: <46912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46912#issuecomment-456492837
X-GitHub-Login: larkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also experience this problem with lightdm auto-login. I think the issue is that logind believes that I am logging out as soon as I have logged in:

```
$ loginctl session-status 1           
1 - hinton (1000)
           Since: Fri 2019-01-18 18:39:26 GMT; 3 days ago
          Leader: 1172 (lightdm)
            Seat: seat0; vc7
         Display: :0
         Service: lightdm-autologin; type x11; class user
         Desktop: none+i3
           State: closing
            Unit: session-1.scope
                  └─1172 lightdm --session-child 12 15

Jan 18 18:39:55 limiting-factor systemd[1]: Started Session 1 of user hinton.
```

If I disable autologin, it doesn't go into state:closing, and lists all the child processes in the session.

This degree of systemd/logind voodoo is beyond me, so I haven't been able to understand what it's doing.
