From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: buildPyPIPackage and generated data
Date: Sun, 03 Jul 2016 12:19:09 +0000
Message-ID: <16005.c230150610@nixpkgs.nixlore.dev>
In-Reply-To: <16005@nixpkgs.nixlore.dev>
References: <16005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16005#issuecomment-230150610
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By default it picks the latest version. Optionally a version is passed in. I suppose within Nixpkgs we would always be explicit about the versions.

The reason I mentioned this is because we have stable releases to consider.
PyPI also records and exposes the upload datetime of the archives. If we store that in our JSON, and we store in Nixpkgs the datetime of the stable release, then we can use that to determine the latest version. It will still be possible to change the version (e.g. for security updates) manually.

By not specifying explicit versions the `nixpkgs` repo will always remain up to date.
