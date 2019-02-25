From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 62: python-2.7.15: 1 advisory
Date: Mon, 25 Feb 2019 20:08:16 +0000
Message-ID: <56367.c467163562@nixpkgs.nixlore.dev>
In-Reply-To: <56367@nixpkgs.nixlore.dev>
References: <56367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56367#issuecomment-467163562
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Modules/_pickle.c in Python before 3.7.1 has an integer overflow via a large LONG_BINPUT value that is mishandled during a "resize to twice the size" attempt. This issue might cause memory exhaustion, but is **only relevant if the pickle format is used for serializing tens or hundreds of gigabytes of data**.

Highly doubt anyone is using pickle for that. This seems like an issue that can wait until an official patch release.
