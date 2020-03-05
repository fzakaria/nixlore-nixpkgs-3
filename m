From: "zarybnicky" <zarybnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cadence: fix dbus,libjack and missing dependancies
Date: Thu, 05 Mar 2020 19:53:21 +0000
Message-ID: <81098.c595416165@nixpkgs.nixlore.dev>
In-Reply-To: <81098@nixpkgs.nixlore.dev>
References: <81098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81098#issuecomment-595416165
X-GitHub-Login: zarybnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that cadence works. Trying out claudia, packaged here as well, I'm encountering

```
dbus.exceptions.DBusException: org.freedesktop.DBus.Error.NameHasNoOwner: Could not get owner of name 'org.ladish': no such name
```

I found one mention of the problem in mageia - https://bugs.mageia.org/show_bug.cgi?id=17867 - where they've found out that packaging ladish is necessary for claudia to run.
