From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl depends on build-time perl
Date: Fri, 23 Nov 2018 02:41:38 +0000
Message-ID: <50921.c441146118@nixpkgs.nixlore.dev>
In-Reply-To: <50921@nixpkgs.nixlore.dev>
References: <50921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50921#issuecomment-441146118
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the reason this happens so much with perl is that lots of software doesn’t properly differentiate between BUILD_PERL and PERL. They end up using the ```command -v perl``` for the shebang that goes in the output.
