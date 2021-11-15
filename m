From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Setup hook to make Exec= paths absolute in desktop files
Date: Mon, 15 Nov 2021 16:37:14 +0000
Message-ID: <68035.c969092275@nixpkgs.nixlore.dev>
In-Reply-To: <68035@nixpkgs.nixlore.dev>
References: <68035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68035#issuecomment-969092275
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary path thing is a bit messy overall and has caused problems before with our habit of using wrapper scripts for basically all GUI applications, which results in the actual binary path being different from the path in the desktop file and failure to associate a desktop file with a given process. This is currently worked around in kwin with a patch that tries to find the topmost wrapper by cutting off parts of the path until it contains no more `*-wrapped`. This patch was added in #116549.
