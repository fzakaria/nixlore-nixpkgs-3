From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {openresty,nginxModules.brotli}: updates and improvements
Date: Fri, 17 Jan 2020 18:55:52 +0000
Message-ID: <77804.c575751518@nixpkgs.nixlore.dev>
In-Reply-To: <77804@nixpkgs.nixlore.dev>
References: <77804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77804#issuecomment-575751518
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that naming a parameter `src` causes exciting breakage when you `callPackage` it (because `pkgs.src` exists); I broke the nginx build.

Let's try that again...

@GrahamcOfBorg build nginx openresty
