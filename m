From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [discussion] patchShebangs and cross: what tools to use?
Date: Fri, 26 Jan 2018 17:03:02 +0000
Message-ID: <33956.c360843107@nixpkgs.nixlore.dev>
In-Reply-To: <33956@nixpkgs.nixlore.dev>
References: <33956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33956#issuecomment-360843107
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg Agreed. To be clear, I was *not* advocating for building headers separately in general.

On a scale from "bad, but easy on upstream" to "good, fighting upstream", we have

1. Cross compilation as it was before
2. Cross compilation as it is now
3. Headers and binaries still built together, but have separate `allowedRequsites` and leverage `depsTargetTargetPropgated` and `nativeBuildInputs`. (what I was talking about)
4. Headers and binaries built separately. (nice, but quite infeasible now).

The cost from 1 to 2, for example is the `LD=$CC` needed in many places, but I think the benefits out-way it.

For 3 the big idea is we arrange the dependencies to match what we'd have *if* we actually did build the headers separately, but the headers and binaries are in fact separate outputs of the same derivation as today. It's a compromise to try to get at the advantages of 4 while keeping the feasibility of 2. 

--------

(Aside) https://github.com/NixOS/nix/issues/1080, btw, is a similar sort of trick. If we
1. Had the intentional store
2. Could build against something like Darwin's tbd files
3. Used a to-be-rewritten run-time-only store-path "real location" in those TBD files

We'd make any tbd- and header-preserving mass rebuild a non-mass rebuild, as if we built headers and binaries separately and also convinced LD to not care if the dynamic libraries were where we said they were.
