From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage: layers should have a consistent order
Date: Wed, 30 Jan 2019 12:06:15 +0000
Message-ID: <53515.c458920749@nixpkgs.nixlore.dev>
In-Reply-To: <53515@nixpkgs.nixlore.dev>
References: <53515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53515#issuecomment-458920749
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct me if I am wrong, this is how I understand it:

So even if the order is consistent and has no effect on interaction with a registry, it might be not optimal when docker need to merge the layers.

In the worst case the most frequently changing layer is on top:
```
Layer A < - This is the project that changes 
Layer B < - Big package like JDK 
Layer C < - Other dependency
```
On `docker pull`, only A will be pulled transferred, yet while merging layers, docker will have to start from scratch and extract A, then overlay B and C on every change.

Is there some way to improve this case? Maybe an explicit option to put a certain path at the end?
