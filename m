From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] poppler: 0.81.0 -> 0.83.0
Date: Tue, 03 Dec 2019 13:16:01 +0000
Message-ID: <74558.c561161902@nixpkgs.nixlore.dev>
In-Reply-To: <74558@nixpkgs.nixlore.dev>
References: <74558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74558#issuecomment-561161902
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, the pdf2djvu failure looks to be fixed upstream: (woohoo!)

https://github.com/jwilk/pdf2djvu/blob/27b9e028091a2f370367e9eaf37b4bb1cde87b62/doc/changelog#L1

On Tue, 03 Dec 2019 02:42:49 -0800, Jan Tojnar <notifications@github.com> wrote:
> ```ShellSession
> $ nix build -f . xfce.tumbler gnome3.evince zathura kdeApplications.okular frescobaldi bookworm paperwork aesop openscenegraph pdfmod recoll pdfarranger calibre diff-pdf green-pdfviewer gummi valentina diffpdf gImageReader epdfview pdf-quench apvlv nixnote2 qpdfview pdfpc eaglemode xournalpp pqiv krita fbida krop photoqt gimp yacreader gscan2pdf inkscape xournal qcomicbook poppler_data tikzit pdf2djvu pdfgrep pdfsandwich pdftag leela pdf2svg lumina.lumina-pdf mate.atril kdeFrameworks.kfilemetadata gdal --keep-going
> builder for '/nix/store/q608f1xicsnrc7bik550ivcfpasdvnbi-pdf2djvu-0.9.14.drv' failed with exit code 2; last 10 log lines:
>   /nix/store/vgn1sxcj5ma9m5bhjps1q9jx3q2ab27c-gcc-8.3.0/include/c++/8.3.0/bits/unique_ptr.h:316:7: note: candidate: 'std::unique_ptr<_Tp, _Dp>& std::unique_ptr<_Tp, _Dp>::operator=(std::nullptr_t) [with _Tp = GlobalParams; _Dp = std::default_delete<GlobalParams>; std::nullptr_t = std::nullptr_t]'
>          operator=(nullptr_t) noexcept
>          ^~~~~~~~
>   /nix/store/vgn1sxcj5ma9m5bhjps1q9jx3q2ab27c-gcc-8.3.0/include/c++/8.3.0/bits/unique_ptr.h:316:7: note:   no known conversion for argument 1 from 'GlobalParams*' to 'std::nullptr_t'
>   pdf-backend.cc: In static member function 'static void pdf::Renderer::convert_path(pdf::gfx::State*, pdf::splash::Path&)':
>   pdf-backend.cc:503:40: error: invalid conversion from 'const GfxPath*' to 'pdf::gfx::Path*' {aka 'GfxPath*'} [-fpermissive]
>      pdf::gfx::Path *path = state->getPath();
>                             ~~~~~~~~~~~~~~^~
>   make: *** [<builtin>: pdf-backend.o] Error 1
>   make: *** Waiting for unfinished jobs....
> [1 built (1 failed), 0.0 MiB DL]
> error: build of '/nix/store/q608f1xicsnrc7bik550ivcfpasdvnbi-pdf2djvu-0.9.14.drv' failed
> ```
>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/74558#issuecomment-561109561Non-text part: text/html
