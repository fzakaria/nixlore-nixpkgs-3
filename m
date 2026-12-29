From: "kinnrai" <kinnrai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jolt-physics: fix Darwin build and add optional Metal support
Date: Tue, 29 Dec 2026 03:06:02 +0000
Message-ID: <605177.c8172532177@nixpkgs.nixlore.dev>
In-Reply-To: <605177@nixpkgs.nixlore.dev>
References: <605177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605177#issuecomment-8172532177
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eveeifyeve Thanks for the suggestion! I considered a similar approach to #604936, but since the Metal compiler isn't available in the default nixpkgs build environment, I'd prefer to disable Metal by default. Otherwise, the backend can initialize successfully but fail to create compute shaders.

How would you suggest combining the two approaches?
