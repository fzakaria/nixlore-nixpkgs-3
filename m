From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix id mismatches
Date: Mon, 09 Mar 2015 10:29:37 +0000
Message-ID: <6722.c77830127@nixpkgs.nixlore.dev>
In-Reply-To: <6722@nixpkgs.nixlore.dev>
References: <6722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6722#issuecomment-77830127
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A static id is needed when the corresponding software uses that uid/guid to store files to the disk that ought to be interchangeable with other systems. Processes that have a separate uid for privilege separation but never store anything on the hard drive, however, probably don't need a statically assigned id.
