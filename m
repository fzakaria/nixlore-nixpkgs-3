From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 3.0.2 -> 3.1.0
Date: Mon, 11 Nov 2019 01:26:48 +0000
Message-ID: <72952.c552258787@nixpkgs.nixlore.dev>
In-Reply-To: <72952@nixpkgs.nixlore.dev>
References: <72952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72952#issuecomment-552258787
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the hash but note that the `modSha256` I had previously was the one I got on the 19.09 branch.
I compared the downloaded dependencies and it seems that on 19.09 quite a few more dependencies get downloaded, which are the same packages but with different versions, e.g.:
```diff
(...)
 go: finding github.com/xeipuuv/gojsonpointer v0.0.0-20180127040702-4e3ac2762d5f
 go: finding github.com/xeipuuv/gojsonreference v0.0.0-20180127040603-bd5ef7bd5415
 go: finding github.com/xeipuuv/gojsonschema v1.1.0
+go: finding golang.org/x/crypto v0.0.0-20180621125126-a49355c7e3f8
+go: finding golang.org/x/crypto v0.0.0-20180904163835-0709b304e793
+go: finding golang.org/x/crypto v0.0.0-20190211182817-74369b46fc67
+go: finding golang.org/x/crypto v0.0.0-20190308221718-c2843e01d9a2
+go: finding golang.org/x/crypto v0.0.0-20190418165655-df01cb2cc480
 go: finding golang.org/x/crypto v0.0.0-20190701094942-4def268fd1a4
 go: finding golang.org/x/exp v0.0.0-20190121172915-509febef88a4
+go: finding golang.org/x/lint v0.0.0-20181026193005-c67002cb31c3
+go: finding golang.org/x/lint v0.0.0-20190227174305-5b3e6a55c961
+go: finding golang.org/x/lint v0.0.0-20190301231843-5614ed5bae6f
+go: finding golang.org/x/lint v0.0.0-20190313153728-d0100b6bd8b3
 go: finding golang.org/x/lint v0.0.0-20190409202823-959b441ac422
(...)
```

I imagine this happens because 19.09 uses go 1.12 but master uses go 1.13, but I don't know for sure.
So I guess if this commit gets backported, the `modSha256` hash must be changed.
