From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redshift continuously fails
Date: Thu, 02 Mar 2017 15:53:22 +0000
Message-ID: <23363.c283692219@nixpkgs.nixlore.dev>
In-Reply-To: <23363@nixpkgs.nixlore.dev>
References: <23363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23363#issuecomment-283692219
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I'm doing here in the meantime is to define a ```kde-session.target``` like this:

```
[Unit]
BindsTo=graphical-session.target
Description=KDE
Requires=kwalletd5.service xembedsniproxy.service
```

As I also use redshift, that is then ```wantedBy = lib.mkForce [ "graphical-session.target" ];``` as mentioned above.

I then trigger the starting of kde-session.target using an alias after logging in.

It's super ugly, but it works as an interim solution.
