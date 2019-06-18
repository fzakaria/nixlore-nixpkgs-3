From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel 0.27.0
Date: Tue, 18 Jun 2019 16:11:48 +0000
Message-ID: <63451.c503205310@nixpkgs.nixlore.dev>
In-Reply-To: <63451@nixpkgs.nixlore.dev>
References: <63451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63451#issuecomment-503205310
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I commented out the src deps for now. See commit.
> 

I think that's fine given that we had to disable them in Bazel 0.26 anyway. Should we just remove the code, for now, to keep the derivation clean? We can file a separate PR with all of it re-enabled so we have something to start working on?

> bazel now uses python3 by default, and it didn’t build without adding python3 to the custom bash. I’m not sure this is the right thing to do. cc @mboes
> 

I think that this is fine as well. Last time I spoke to the Bazel team, they informed me that Python 3 is going to become the default Python interpreter for Bazel internals and possibly the default toolchain.
