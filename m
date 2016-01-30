From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hg-crecord: switch to same revision, but fetched properly using fetchhg
Date: Sat, 30 Jan 2016 16:18:45 +0000
Message-ID: <12593.c177226932@nixpkgs.nixlore.dev>
In-Reply-To: <12593@nixpkgs.nixlore.dev>
References: <12593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12593#issuecomment-177226932
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle `fetchhg` will uselessly download the complete history of the project and then just use the specified revision. This isn't necessary as there are tarballs available. `fetchFromBitbucket` should do the hash on the actual content of the files using `fetchzip`.
