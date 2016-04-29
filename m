From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Manual: misleading description for '' multi-line quotes
Date: Fri, 29 Apr 2016 15:36:56 +0000
Message-ID: <15076.c215762714@nixpkgs.nixlore.dev>
In-Reply-To: <15076@nixpkgs.nixlore.dev>
References: <15076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15076#issuecomment-215762714
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, because it **is** intelligent, it can break here-documents.
Given default.nix:
```
{
  test = ''
    cat <<EOF
      multiline text
    EOF
   #comment
  '';
}
```
we will get an error
```
$ eval "$(eval echo -e "$(nix-instantiate --eval -E "(import ./default.nix).test")")"
-bash: warning: here-document at line 33 delimited by end-of-file (wanted `EOF')
   multiline text
 EOF
#comment
```
