From: "pdg137" <pdg137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Specifying a trailing-slash-less path with nginx alias feature results in path traversal error
Date: Sat, 23 Sep 2023 00:18:37 +0000
Message-ID: <86025.c1732143697@nixpkgs.nixlore.dev>
In-Reply-To: <86025@nixpkgs.nixlore.dev>
References: <86025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86025#issuecomment-1732143697
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For people who come here searching for this error, if you want to alias a single file, you can do something like this:

```conf
    location = /assets/whatever.css {
        root /;
        try_files ${./myfile.css} ${./myfile.css};
    }
```

[source](https://serverfault.com/questions/817607/most-efficient-way-to-serve-a-single-file-for-entire-server-block)
