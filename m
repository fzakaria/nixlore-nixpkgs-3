From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: change default keyType to ec256
Date: Tue, 24 Mar 2020 14:20:35 +0000
Message-ID: <83121.c603266785@nixpkgs.nixlore.dev>
In-Reply-To: <83121@nixpkgs.nixlore.dev>
References: <83121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83121#issuecomment-603266785
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I've tested this scenario on two Android devices (versions 8.1.0 and 10) against an ECDSA P-256 certificate (https://ecc256.badssl.com) using [Httper](https://play.google.com/store/apps/details?id=org.mushare.httper), which uses Okhttp3: https://github.com/MuShare/Httper-Android/blob/99a59acb60d82cb80455d78b0c271b8efd3a34b7/app/src/main/java/org/mushare/httper/utils/RestClient.java#L9

It works:
![signal-attachment-2020-03-24-171304_001](https://user-images.githubusercontent.com/1643293/77435405-547a4080-6df3-11ea-8128-d1e23341da4e.png)
![signal-attachment-2020-03-24-171304_002](https://user-images.githubusercontent.com/1643293/77435413-56440400-6df3-11ea-9d02-daf63f189fd4.png)

iOS ATS results I've linked to above are specifically for iOS HTTPS client, not [`WKWebView`](https://developer.apple.com/documentation/webkit/wkwebview), see: https://developer.apple.com/documentation/bundleresources/information_property_list/nsapptransportsecurity
