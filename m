From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setup hooks are polluting NIX_LDFLAGS
Date: Mon, 07 May 2018 20:39:18 +0000
Message-ID: <40046.c387198572@nixpkgs.nixlore.dev>
In-Reply-To: <40046@nixpkgs.nixlore.dev>
References: <40046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40046#issuecomment-387198572
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setup hooks are 1 once *per "role"*; calls with the same role are indeed deduplicated already. This is because using using, e.g. the C compiler, as a `nativeBuildInput` vs `depsBuildBuild` is a fundamentally different thing; the setup hook is called with a different dynamic scope. Reverting https://github.com/NixOS/nixpkgs/commit/469fd8983276d851c19827cd9e78a89dd53a5914 will make this OK.
