From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: add a version of curl which knows where to find ca-bundle.crt
Date: Thu, 04 Dec 2014 17:58:07 +0000
Message-ID: <5182.c65673748@nixpkgs.nixlore.dev>
In-Reply-To: <5182@nixpkgs.nixlore.dev>
References: <5182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5182#issuecomment-65673748
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One possible problem I see here derives from the fact that we may need to call curl from another application to download things via SSL (this is exactly my case). We certainly can execvpe() it to modify the environment, but in this case we would have to complicate application's setup. At configure stage, we probably would have to 1) detect if target system's curl provides ca-bundle or not; 2) If not, detect the _real_ location of the file and pass it via SSL_CERT_FILE.
Here comes the question, how do other distros do? I'm not sure, but I think they provide full version of curl. IMHO NixOS should at least offer such option too.
