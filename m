From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv setup: disallow references to the build directory
Date: Thu, 22 Dec 2016 18:37:52 +0000
Message-ID: <21287.c268862463@nixpkgs.nixlore.dev>
In-Reply-To: <21287@nixpkgs.nixlore.dev>
References: <21287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21287#issuecomment-268862463
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if that counts as "legitimate" but any package containing debug information will have references to its build paths (for binary text to source code lines mappings). We probably want to disable this in `enableDebugInfo`.
