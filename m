From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl: init at v1.8.1
Date: Mon, 16 Oct 2017 23:06:40 +0000
Message-ID: <30450.c337069387@nixpkgs.nixlore.dev>
In-Reply-To: <30450@nixpkgs.nixlore.dev>
References: <30450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30450#issuecomment-337069387
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also only need `kubectl` and currently I'm using

```pkgs.kubernetes.override { components = [ "cmd/kubectl" ]; })```

and it works without problems. 

It's slightly annoying that I have to compile and it takes a long time and lots of memory (I had to add a swapfile just to be able to compile this). But I think it'd be better if we just add this line to `all-packages.nix` and get binary caches from Hydra without depending on a prebuilt binary.
