From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages attempt to run `make check` while cross compiling
Date: Sun, 15 Oct 2017 23:37:07 +0000
Message-ID: <30437.c336750404@nixpkgs.nixlore.dev>
In-Reply-To: <30437@nixpkgs.nixlore.dev>
References: <30437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30437#issuecomment-336750404
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 and I discussed this. His plan was to just be explicit, setting `doCheck = stdenv.hostPlatform == stdenv.buildPlatform` where appropriate.
