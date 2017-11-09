From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add visual studio code editor
Date: Thu, 09 Nov 2017 07:36:30 +0000
Message-ID: <14418.c343071196@nixpkgs.nixlore.dev>
In-Reply-To: <14418@nixpkgs.nixlore.dev>
References: <14418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14418#issuecomment-343071196
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ledettwy The binary distribution of vscode is non-free.  The source distribution as hosted on github is licensed under MIT, but it cannot access the marketplace (i.e., the extensions) out of the box.  It is not clear to me what would happen if we were to patch the open-source version to access the marketplace (you just need to modify a single JSON file).

The original vscode derivation (this PR) was built from source, but it is fundamentally broken since it needs to access the network during the build (#14447).  The current tracking issue for the from-source build is #26698.
