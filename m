From: "AdrianVovk" <AdrianVovk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: useACMEHost does not add subdomain as valid to SSL certificate
Date: Thu, 17 May 2018 18:26:26 +0000
Message-ID: <40593.c389963473@nixpkgs.nixlore.dev>
In-Reply-To: <40593@nixpkgs.nixlore.dev>
References: <40593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40593#issuecomment-389963473
X-GitHub-Login: AdrianVovk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar A simple solution could be something like this:
```
virtualHosts."carbon.sh" {
     [...]
     relatedDomains = [ "source.carbon.sh"];
     [...]
}
```

The option could be called `subdomains` but that might be a little misleading. `sslAcceptedDomains`? But that could just work with ACME the same way server aliases work. Then the subdomain can use `useACMEHost` and it should work
