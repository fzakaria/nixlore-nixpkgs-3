From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: 0.4.1 -> 1.0.0
Date: Tue, 25 Dec 2018 16:55:35 +0000
Message-ID: <52437.c449862932@nixpkgs.nixlore.dev>
In-Reply-To: <52437@nixpkgs.nixlore.dev>
References: <52437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52437#issuecomment-449862932
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed this, along with an array of other commits to fix the behavior reported here:

be96560327748a6f1b9fc7201df522449f3f765c
c6ecb3887f2adb423939a058ff141ae4a82d7315
6fcebb6427de9e5eb105d2057614c8adce6ad17d
79d21285dd91222aa4cdbbda4e33f19e2e32aa83
60176e005dd466727bd9bde8fbeb01f39ddee37e
af53114a093a57649bb6c827da0618fd4b42c82e

---

Things to note:

  - ONNX converters are still broken
  - The new C++ `libtorch` library for the Hybrid Frontend is not shipped, so Python is the only inference language available.
  - These should probably be pulled into `release-18.09` (though I probably won't need this, myself)

Those can be fixed in further PRs.
