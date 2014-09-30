From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash vulnerable to CVE-2014-7186
Date: Tue, 30 Sep 2014 22:11:19 +0000
Message-ID: <4299.c57391261@nixpkgs.nixlore.dev>
In-Reply-To: <4299@nixpkgs.nixlore.dev>
References: <4299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4299#issuecomment-57391261
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can someone who has updated to 21c12b40652d4aee0f3b58bcd8993c66733f9bbe confirm that CVE-2014-7186 (which is the summary of this issue) is really fixed?

It's totally not obvious to me that it is... patch 049 appears to be the same one that we had before, and patch 050 appears to be the one that adds a prefix and suffix to inherited environment vars, but it's not clear to me how that is related to this CVE.

You can check with this snippet:
``` bash
bash -c 'true <<EOF <<EOF <<EOF <<EOF <<EOF <<EOF <<EOF <<EOF <<EOF <<EOF <<EOF <<EOF <<EOF <<EOF' || echo "CVE-2014-7186 vulnerable, redir_stack"
```
If your system is vulnerable, it will echo the text "CVE-2014-7186 vulnerable, redir_stack".
