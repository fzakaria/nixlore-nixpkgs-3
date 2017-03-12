From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: switch to build from source & mostly fix on Darwin
Date: Sun, 12 Mar 2017 06:57:39 +0000
Message-ID: <23776.c285926523@nixpkgs.nixlore.dev>
In-Reply-To: <23776@nixpkgs.nixlore.dev>
References: <23776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23776#issuecomment-285926523
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed an update but I still don't think it's quite working. The trickiness arises because `localkube` needs to be a static linux cgo binary and we can't build those nicely right now, especially not on Darwin. So I'm telling it to get `localkube` automatically from upstream instead. It's not ideal but it should behave the same way. Unfortunately when I run `minikube start`, it starts the VM just fine, copies `localkube` to it, but then `status` shows me that `localkube` is stopped. I need to look into what's wrong there, but I'm going to bed now 😄
