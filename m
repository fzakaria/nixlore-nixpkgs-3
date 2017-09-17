From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs service: add support for TLS communication
Date: Sun, 17 Sep 2017 20:00:14 +0000
Message-ID: <27340.c330079307@nixpkgs.nixlore.dev>
In-Reply-To: <27340@nixpkgs.nixlore.dev>
References: <27340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27340#issuecomment-330079307
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm Just to clarify if:
1.  `tlsKeyPath = /path/key.pem;`  
  a. copies the key to nix store if `types.path` 
  b. gives an error of type missmatch if `types.str`;
2.  `tlsKeyPath = "/path/key.pem";`  creates a symlink from `/etc/static/ssl/glusterfs.key` -> `/path/key.pem` for both cases

You are saying in that case 1b fails but still has copied the key to the store?

Is case 2 always "safe" if I give it a string? And 1 is always "unsafe"?
