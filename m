From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: roaming laptop: network proxy configuration
Date: Sun, 23 Jul 2017 22:57:12 +0000
Message-ID: <27535.c317288309@nixpkgs.nixlore.dev>
In-Reply-To: <27535@nixpkgs.nixlore.dev>
References: <27535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27535#issuecomment-317288309
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make it really automatic you could write a [PAC](https://developer.mozilla.org/en-US/docs/Web/HTTP/Proxy_servers_and_tunneling/Proxy_Auto-Configuration_(PAC)_file) file and configure a webserver to serve it locally. I don't know which programs support proxy auto-configuration though, probably only browsers.

Something like this should do it:

```javascript
function FindProxyForURL(url, host) {
  // at work
  if (shExpMatch(myIpAddress(), "10.0.*")) {
    return "PROXY 10.0.1.200:8118";
  }
  // at home
  return "DIRECT";
}
```

update: curl [doesn't](https://curl.haxx.se/docs/faq.html#Does_curl_support_Javascript_or) so this rules out a lot of programs.
