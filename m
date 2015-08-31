From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP] Make GCC 5.x the default
Date: Mon, 31 Aug 2015 17:30:40 +0000
Message-ID: <8729.c136436847@nixpkgs.nixlore.dev>
In-Reply-To: <8729@nixpkgs.nixlore.dev>
References: <8729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8729#issuecomment-136436847
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the cooperation between packages using different ABI can be a problem, e.g. passing the affected containers (`std::string` implementation changes). Theoretically, if one is inconsistent, e.g. when using gstreamer plugins or similar dynamic mechanism where we don't always enforce they're built from the same nixpkgs version...
