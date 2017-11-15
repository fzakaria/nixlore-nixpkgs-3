From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk can't install on macOS
Date: Wed, 15 Nov 2017 10:50:37 +0000
Message-ID: <31679.c344556345@nixpkgs.nixlore.dev>
In-Reply-To: <31679@nixpkgs.nixlore.dev>
References: <31679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31679#issuecomment-344556345
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar 
For some reason the commit https://github.com/NixOS/nixpkgs/commit/b241bcf38881be764180c66fa9c713d0d44135c5 which updated the version of `google-cloud-sdk` also made `google-compute-engine` a dependency. This is definitely a mistake since `google-cloud-sdk` is purely a client library while the latter is a package for (Linux) hosts deployed on GCE.
