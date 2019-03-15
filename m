From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble building eclipse 3.5.2 in old nixpkgs from 2010 (aside: referencing "expired" binary caches)
Date: Fri, 15 Mar 2019 16:17:15 +0000
Message-ID: <57666.c473349414@nixpkgs.nixlore.dev>
In-Reply-To: <57666@nixpkgs.nixlore.dev>
References: <57666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57666#issuecomment-473349414
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>@7c6f434c To be fair, currently the problem seems to be a matter of the old sha256 interface having been removed or somesuch / the cache being reorganized. Though in the theoretical case that sha256 is insecure I'm not sure what to do about that. 

Arguably, there are multiple issues.

0. It would be nice to have a published policy for retention/resource management in binary cache, as well as in tarball cache. I frankly have no idea if failure to grab from binary cache is a misconfiguration on your part, a weird effect of long-term compatibility or just the file having been finally garbage-collected. The same question but separately — about tarball cache.

1. One could try to fetch from upstream URLs; even if they were already HTTPS and unaccessible to bootstrap curl, we could write a script to export a list of urls and just prefetch them.

1a. We do not always write the list of URLs correctly, i.e. in a way that takes into account upstream policies on moving old sources to a slower archive mirror.

2. Even if tarball cache URLs have changed, exporting them, auto-rewriting and prefetching might still work.

2a. If sha256 is insecure and sha256-addressing is retired, it is possible to have a script with all correspondences between old SHA256 URLs and whatever new scheme for tarballs is supported (for tarballs that are retained, see point 0).
