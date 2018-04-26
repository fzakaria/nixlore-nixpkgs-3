From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Implement standardized "use flags" for Nixpkgs
Date: Thu, 26 Apr 2018 23:28:50 +0000
Message-ID: <39580.c384819037@nixpkgs.nixlore.dev>
In-Reply-To: <39580@nixpkgs.nixlore.dev>
References: <39580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39580#issuecomment-384819037
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! I like the idea of some standardized build options. Some initial thoughts:

- It would have to be well documented.
- I'm not sure how to get consensus on the global default values. They are important because they can influence what is built on Hydra and available in the binary cache.
- Whats the interaction with default values in a package expresson? For instance, what happens if the global option `withGTK=false` but the `qemu` expression has `withGTK ? true` ? IMO defaults in the package should have priority over global option defaults but I'm not sure your implementation does that.
