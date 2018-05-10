From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minikube fixes and hyperkit driver
Date: Thu, 10 May 2018 22:00:13 +0000
Message-ID: <40188.c388199172@nixpkgs.nixlore.dev>
In-Reply-To: <40188@nixpkgs.nixlore.dev>
References: <40188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40188#issuecomment-388199172
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a way to disable the kubectl download message when generating shell completions, and so I removed kubernetes/kubectl as a dependency entirely.  I don't know if that's ideal, since normal usage of minikube requires kubectl, and minikube will download kubectl on its own if kubectl isn't installed.  Maybe in nixpkgs terms it's a native build input?
