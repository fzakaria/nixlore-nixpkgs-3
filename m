From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minikube fixes and hyperkit driver
Date: Thu, 10 May 2018 18:36:13 +0000
Message-ID: <40188.c388144838@nixpkgs.nixlore.dev>
In-Reply-To: <40188@nixpkgs.nixlore.dev>
References: <40188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40188#issuecomment-388144838
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the ld flags I added in order to download kubeadm also fix #31602, which means we don't need to download localkube ourselves and pass it through the binary data.  I've verified that I can delete the local cache, run `minikube start` with the localkube bootstrapper, and it will download and use it successfully.  From reading these issues it seems like minikube used to try to download localkube into the store, but now it uses `~/.minikube`.
