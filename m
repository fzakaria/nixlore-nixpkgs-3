From: "cprussin" <cprussin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Instructions for generating hashed passwords for mosquitto are incorrect
Date: Thu, 22 Oct 2020 05:44:27 +0000
Message-ID: <27996.c714244095@nixpkgs.nixlore.dev>
In-Reply-To: <27996@nixpkgs.nixlore.dev>
References: <27996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27996#issuecomment-714244095
X-GitHub-Login: cprussin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:wave: @Mic92 @richardlarocque not sure if this is important to ya'll but I recently butted up against this, because `mosquitto_passwd` is pretty awful to use when generating the hashed password from some cli password manager (as it doesn't take stdin or stdout and so you have to deal with writing a temp file and cleaning it up & securing it & parsing it & etc).

I figured there had to be a better way, and it turns out that `mkpasswd -m sha-512` works just fine, you just have to suffix the output with `==`.  i.e.:

```sh
echo mypasswd | mkpasswd -m sha-512 -s | sed 's/$/==/'
```

Let me know if ya'll think a note about this is appropriate in nixpkgs and I'll be happy to open a PR to add it.

**EDIT** sorry for the necrobump, I just realized how old this issue is.  My comment stands though, let me know if ya'll want the note.
