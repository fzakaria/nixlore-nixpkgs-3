From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weston now compiles ! but I could not run it
Date: Mon, 15 Jul 2013 19:07:47 +0000
Message-ID: <649.c20995751@nixpkgs.nixlore.dev>
In-Reply-To: <649@nixpkgs.nixlore.dev>
References: <649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/649#issuecomment-20995751
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this on a machine with Intel graphics (I have added myself to the "tty" and "video" group):

```
$ ./result/bin/weston-launch --tty /dev/tty1
failed to open pam session: 14: Cannot make/remove an entry for the specified session
```

In the journal I find this:

```
Jul 15 19:05:43 mini-nixos weston-launch[14451]: pam_unix(login:session): session opened for user bfo by LOGIN(uid=1000)
Jul 15 19:05:43 mini-nixos dbus[1627]: [system] Rejected send message, 2 matched rules; type="method_call", sender=":1.86" (uid=1000 pid=14451 comm="./result/bin/weston-launch --tty /dev/tty1 ") interface="org.freedesktop.login1.Manager" member="C...ma81kjvr34cx-system")
Jul 15 19:05:43 mini-nixos weston-launch[14451]: pam_systemd(login:session): Failed to create session: Access denied
Jul 15 19:05:43 mini-nixos weston-launch[14451]: pam_loginuid(login:session): set_loginuid failed
```

Running with sudo results in the same error.
