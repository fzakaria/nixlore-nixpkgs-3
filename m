From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cloud-cpp: 0.11.0 -> 0.12.0
Date: Fri, 30 Aug 2019 18:28:00 +0000
Message-ID: <67769.c526702861@nixpkgs.nixlore.dev>
In-Reply-To: <67769@nixpkgs.nixlore.dev>
References: <67769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67769#issuecomment-526702861
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a commit on top which fixes wrapping this package with pkgs.enableDebugging.

Otherwise, `(pkgs.enableDebugging pkgs.google-cloud-cpp)` would fail like this:
```
In file included from /build/source/google/cloud/storage/internal/object_streambuf.h:20:0,
                 from /build/source/google/cloud/storage/internal/object_streambuf.cc:15:
/build/source/google/cloud/storage/internal/http_response.h: In constructor 'google::cloud::storage::v1::internal::ObjectWriteStreambuf::ObjectWriteStreambuf(std::unique_ptr<google::cloud::storage::v1::internal::ResumableUploadSession>, std::size_t, std::unique_ptr<google::cloud::storage::v1::internal::HashValidator>)':
/build/source/google/cloud/storage/internal/http_response.h:33:8: error: '*((void*)(&<anonymous>)+40).google::cloud::storage::v1::internal::HttpResponse::status_code' may be used uninitialized in this function [-Werror=maybe-uninitialized]
 struct HttpResponse {
        ^~~~~~~~~~~~
/build/source/google/cloud/storage/internal/http_response.h:33:8: error: '*((void*)(&<anonymous>)+40).google::cloud::storage::v1::internal::HttpResponse::status_code' may be used uninitialized in this function [-Werror=maybe-uninitialized]
 struct HttpResponse {
        ^~~~~~~~~~~~
/build/source/google/cloud/storage/internal/http_response.h: In member function 'google::cloud::v0::StatusOr<google::cloud::storage::v1::internal::HttpResponse> google::cloud::storage::v1::internal::ObjectWriteStreambuf::FlushFinal()':
/build/source/google/cloud/storage/internal/http_response.h:33:8: error: '*((void*)(&<anonymous>)+40).google::cloud::storage::v1::internal::HttpResponse::status_code' may be used uninitialized in this function [-Werror=maybe-uninitialized]
 struct HttpResponse {
        ^~~~~~~~~~~~
/build/source/google/cloud/storage/internal/http_response.h:33:8: error: '*((void*)(&<anonymous>)+40).google::cloud::storage::v1::internal::HttpResponse::status_code' may be used uninitialized in this function [-Werror=maybe-uninitialized]
 struct HttpResponse {
        ^~~~~~~~~~~~
/build/source/google/cloud/storage/internal/http_response.h: In member function 'google::cloud::v0::StatusOr<google::cloud::storage::v1::internal::HttpResponse> google::cloud::storage::v1::internal::ObjectWriteStreambuf::Flush()':
/build/source/google/cloud/storage/internal/http_response.h:33:8: error: '*((void*)(&<anonymous>)+40).google::cloud::storage::v1::internal::HttpResponse::status_code' may be used uninitialized in this function [-Werror=maybe-uninitialized]
 struct HttpResponse {
        ^~~~~~~~~~~~
/build/source/google/cloud/storage/internal/http_response.h:33:8: error: '*((void*)(&<anonymous>)+40).google::cloud::storage::v1::internal::HttpResponse::status_code' may be used uninitialized in this function [-Werror=maybe-uninitialized]
 struct HttpResponse {
        ^~~~~~~~~~~~
cc1plus: all warnings being treated as errors

```
