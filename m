From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Fri, 16 Dec 2016 10:15:49 +0000
Message-ID: <21150.r13305069@nixpkgs.nixlore.dev>
In-Reply-To: <21150@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#pullrequestreview-13305069
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Commented on several things.

If the package has dbus .service files you can enable them by adding `sssd` to `services.dbus.packages`. But I don't think it needs to have them, daemons can just register themselves in D-Bus when they start (should work out of the box).

Also let's just add PAM modules when SSSD is enabled. Not sure what to do about Kerberos... I don't think we have any module system for it right now (disclaimer: I know barely a thing about Kerberos).
