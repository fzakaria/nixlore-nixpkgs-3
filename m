From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opening libreoffice writer's open dialog causes an immediate quit of the application
Date: Tue, 16 Jul 2013 07:45:16 +0000
Message-ID: <759.c21026238@nixpkgs.nixlore.dev>
In-Reply-To: <759@nixpkgs.nixlore.dev>
References: <759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/759#issuecomment-21026238
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Jul 15, 2013 at 02:22:25PM -0700, coreyoconnor wrote:

> (still investigating details)
> 1. Installed libreoffice from the binary cache using "nix-env -i libreoffice". 
> 2. executed "swriter"
> 3. opened the "open document" dialog
> 
> What I'd expect is for the open dialog to appear. Instead swriter immediately exits.
> 
> todo:
> - fault or normal exit?
> - backtrace if fault?
> - are my local nixos/nixpkgs modifications responsible?

I wonder if it can be caused by the usual "_PLUGIN_" kind of env vars, that
might load a crashing shared object at the time of dialog open. Can you try
clearing them, for soffice?
