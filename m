From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapproxy: Added additional dependency boto3, needed for s3 cache support
Date: Tue, 18 Feb 2020 07:18:01 +0000
Message-ID: <80410.c587316281@nixpkgs.nixlore.dev>
In-Reply-To: <80410@nixpkgs.nixlore.dev>
References: <80410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80410#issuecomment-587316281
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's still an optional dependency, they have try..catch logic around their import to ensure it doesn't break at runtime, and will only error if you try to then use the caches service.....

That being said, I just realized this is an application and not a python-module. I guess it would be hard to inject as you would have to override the derivation.
