From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [RFC/WIP] multiple-outputs: Change the order of outputs to have binaries in the primary output
Date: Mon, 18 Apr 2016 11:14:55 +0000
Message-ID: <14766.c211334636@nixpkgs.nixlore.dev>
In-Reply-To: <14766@nixpkgs.nixlore.dev>
References: <14766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14766#issuecomment-211334636
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that is pretty much inevitable. Even currently (as in before this PR) `environment.systemPackages = [ pkgs.curl ];` doesn't refer to `curl.dev`.

Also cases like `services.httpd.package = pkgs.apacheHttp_2_4;` - that probably shouldn't refer to the dev output either.
