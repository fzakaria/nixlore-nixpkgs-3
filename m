From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Mon, 17 Dec 2018 16:11:46 +0000
Message-ID: <52379.c447900873@nixpkgs.nixlore.dev>
In-Reply-To: <52379@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#issuecomment-447900873
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, full compatibility might be hard to reach (but we normally allow this is the refactoring improves other things).

I guess the cleanest appoach would be to have an internal package set with `newScope`, so that one could do things like `tesseract.override { tesseractWithoutData = tesseract.tesseractWithoutData.override {…}; }`
