From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unzip: CVE-2019-13232
Date: Fri, 19 Jul 2019 08:22:05 +0000
Message-ID: <64909.c513140334@nixpkgs.nixlore.dev>
In-Reply-To: <64909@nixpkgs.nixlore.dev>
References: <64909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64909#issuecomment-513140334
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error ``invalid zip file with overlapped components (possible zip bomb)`` is provided by the security patch, it detects a potential zip bomb and fails in case it does. Ideally we would patch the test and provide it to the upstream, as this CVE patch will get into upstream zip sooner or later. Also, we can look at what Debian does, as they shipped it already too.
