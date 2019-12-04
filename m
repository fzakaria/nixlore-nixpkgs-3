From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: fix build with poppler-0.83
Date: Wed, 04 Dec 2019 01:22:54 +0000
Message-ID: <74955.c561432166@nixpkgs.nixlore.dev>
In-Reply-To: <74955@nixpkgs.nixlore.dev>
References: <74955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74955#issuecomment-561432166
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the source code, it will not be sufficient:

https://github.com/LibreOffice/core/blob/60e8941fd581bb06cbf6be62edb8c387e7c07812/sdext/source/pdfimport/xpdfwrapper/wrapper_gpl.cxx#L71

`GlobalParams` need to be `std::unique_ptr`, see this Inkscape patch:

https://gitlab.com/inkscape/inkscape/merge_requests/1088/diffs

I will create patch tomorrow if nobody beats me to it.
