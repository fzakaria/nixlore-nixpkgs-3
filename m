From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: change default keyType to ec256
Date: Tue, 24 Mar 2020 10:48:09 +0000
Message-ID: <83121.c603166867@nixpkgs.nixlore.dev>
In-Reply-To: <83121@nixpkgs.nixlore.dev>
References: <83121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83121#issuecomment-603166867
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, iOS apps definitely supports TLS ECDSA: [ssllabs.com/ssltest/viewClient.html?name=Apple%20ATS&version=9&platform=iOS%209&key=112](https://www.ssllabs.com/ssltest/viewClient.html?name=Apple%20ATS&version=9&platform=iOS%209&key=112) ([ATS docs](https://developer.apple.com/documentation/bundleresources/information_property_list/nsapptransportsecurity))
> 
> Same with Android, going as far back as Android 5: [ssllabs.com/ssltest/viewClient.html?name=Android&version=5.0.0&key=88](https://www.ssllabs.com/ssltest/viewClient.html?name=Android&version=5.0.0&key=88)
> 
> @Mic92 I can help look into why it's happening (but would be a better fit for a new issue).

I think this is just the web browser. In example can you confirm you can connect to a web server using a non-browser application. For me okhttp on Android broke with ec384 ceritificates. Okhttp uses Android's builtin TLS stack for connection. My girlfriends IPhone also failed to connect after upgrading the certificate. The webview of the application itself worked but not the internal http client that connected to the API. I don't think this should be moved to a new issue because the whole point of this PR is finding a default that works reasonable well with current platforms.
