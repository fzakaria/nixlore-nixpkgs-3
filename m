From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken swraid boot/shutdown sequence
Date: Thu, 05 May 2016 09:55:58 +0000
Message-ID: <15226.c217115660@nixpkgs.nixlore.dev>
In-Reply-To: <15226@nixpkgs.nixlore.dev>
References: <15226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15226#issuecomment-217115660
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I saw that kernel code, but I don't know how to interpret it. A signal to what process would be triggering that?

From a quick look it looks like it's called from a kernel thread called raid1d (or the like). Actually quite surprising if that's true and sending random signals to kernel threads actually works and does something; but after all, it seems prepared for that.
