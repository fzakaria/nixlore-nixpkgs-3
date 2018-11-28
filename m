From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv4: init at 4.0.0
Date: Wed, 28 Nov 2018 05:48:42 +0000
Message-ID: <51027.c442328151@nixpkgs.nixlore.dev>
In-Reply-To: <51027@nixpkgs.nixlore.dev>
References: <51027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51027#issuecomment-442328151
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this result in building issues as well?

The library builds successfully but the python bindings are in the wrong place.
 
Before disabling or adding warnings I would like to try out the suggestion in the linked issue that brings back the old behaviour:

* `OPENCV_SKIP_PYTHON_LOADER=ON`
* `OPENCV_PYTHON3_INSTALL_PATH=...site/dist-packages location...`

I have some time to work on this tomorrow evening.
