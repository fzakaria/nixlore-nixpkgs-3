From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Do not verify SSL peer when fetching sources
Date: Wed, 31 May 2017 13:31:24 +0000
Message-ID: <26273.c305187147@nixpkgs.nixlore.dev>
In-Reply-To: <26273@nixpkgs.nixlore.dev>
References: <26273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26273#issuecomment-305187147
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More details on `fetchdarcs`. Darcs uses libcurl and there is no code in Darcs that would make it possible to configure libcurl to skip peer verification (this has to be done by calling `curl_easy_setopt(curl, CURLOPT_SSL_VERIFYPEER, FALSE)`). I also don’t think there is a way to influence the options of libcurl via environment, so it looks like, indeed, the only choice we have is to allow darcs to verify its peers.
