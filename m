From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: polkit prompt shows multiple users
Date: Fri, 06 Dec 2019 03:16:05 +0000
Message-ID: <75075.c562414978@nixpkgs.nixlore.dev>
In-Reply-To: <75075@nixpkgs.nixlore.dev>
References: <75075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75075#issuecomment-562414978
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the patches used in ubuntu and also debian
* https://git.launchpad.net/ubuntu/+source/policykit-1/tree/debian/patches

The default upstream for `addAdminRule` is 
```
polkit.addAdminRule(function(action, subject) {
  return ["unix-group:wheel"];
});
```

So seemingly ubuntu and many other distro's aren't doing what we are doing.

We use
```
polkit.addAdminRule(function(action, subject) {
  return ["unix-user:0", "unix-group:wheel"];
});
```
for probably a specific reason at some point in time.
