From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add package xbrightness
Date: Fri, 16 Jan 2015 08:53:39 +0000
Message-ID: <5801.c70224869@nixpkgs.nixlore.dev>
In-Reply-To: <5801@nixpkgs.nixlore.dev>
References: <5801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5801#issuecomment-70224869
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't use a custom builder.sh please. The buildPhase is already `make $makeFlags` you don't need to reimplement it. You can specify configurePhase and installPhase directly in the derivation.
