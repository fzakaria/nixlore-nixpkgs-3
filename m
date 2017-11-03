From: "bnikolic" <bnikolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cc-wrapper: Fix bug if dynamicLinker not found
Date: Fri, 03 Nov 2017 22:22:55 +0000
Message-ID: <31209.c341841791@nixpkgs.nixlore.dev>
In-Reply-To: <31209@nixpkgs.nixlore.dev>
References: <31209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31209#issuecomment-341841791
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Because

dynamicLinker=()

in bash unbinds the variable.

(Try it! E.g.

  set -u
  vv="dkj"
  vv=()
  echo $vv
    
fails with unbound variable)
