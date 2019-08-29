From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cage: init at 0.1.1
Date: Thu, 29 Aug 2019 01:17:42 +0000
Message-ID: <67652.r281177629@nixpkgs.nixlore.dev>
In-Reply-To: <67652@nixpkgs.nixlore.dev>
References: <67652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67652#pullrequestreview-281177629
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't get cage to run without having xwayland on my path. (I have an X11 DE)

may want to wrap the executable with 
```
postFixup = ''
  wrapProgram $out/bin/cage --prefix PATH "${xwayland}"
'';
```
