From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Containers with unified cgroup hierarchy are broken on 18.09
Date: Sun, 21 Oct 2018 08:50:06 +0000
Message-ID: <48749.c431650662@nixpkgs.nixlore.dev>
In-Reply-To: <48749@nixpkgs.nixlore.dev>
References: <48749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48749#issuecomment-431650662
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, mystery solved:
Template units (like `container@` ) implicitly get assigned a cgroup that groups together all template instances. E.g.
```
           │   │ ├─hello.slice
           │   │ │ ├─hello@a.service
           │   │ │ │ └─2154 /run/current-system/sw/bin/yes a
           │   │ │ └─hello@b.service
           │   │ │   └─2155 /run/current-system/sw/bin/yes b

```

**So probably has nothing to do with our problem. Alas**
