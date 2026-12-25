From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prusa-slicer: fails to build
Date: Fri, 25 Dec 2026 09:08:52 +0000
Message-ID: <607155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607155
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug
```
In file included from /build/source/src/libslic3r/Fill/FillEnsuring.cpp:21:
/build/source/src/libslic3r/../libslic3r/AABBTreeLines.hpp:38:28: error: no matching function for call to 'distance_to_squared'
   38 |         squared_distance = line_alg::distance_to_squared(line, origin.template cast<typename LineType::Scalar>(), &nearest_point);
      |                            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/src/libslic3r/../libslic3r/AABBTreeIndirect.hpp:583:44: note: in instantiation of member function 'Slic3r::AABBTreeLines::detail::IndexedLinesDistancer<Slic3r::Line, Slic3r::A>
  583 |             Vector c_candidate = distancer.closest_point_to_origin(node.idx, sqr_dist);
      |                                            ^
/build/source/src/libslic3r/../libslic3r/AABBTreeLines.hpp:254:38: note: in instantiation of function template specialization 'Slic3r::AABBTreeIndirect::detail::squared_distance_to_indexed_>
  254 |     return AABBTreeIndirect::detail::squared_distance_to_indexed_primitives_recursive(distancer, size_t(0), Scalar(0), max_sqr_dist,
      |                                      ^
/build/source/src/libslic3r/../libslic3r/AABBTreeLines.hpp:365:40: note: in instantiation of function template specialization 'Slic3r::AABBTreeLines::squared_distance_to_indexed_lines<Slic3>
  365 |         auto distance = AABBTreeLines::squared_distance_to_indexed_lines(lines, tree, p, nearest_line_index_out, nearest_point_out);
      |                                        ^
/build/source/src/libslic3r/../libslic3r/AABBTreeLines.hpp:381:32: note: in instantiation of function template specialization 'Slic3r::AABBTreeLines::LinesDistancer<Slic3r::Line>::distance_>
  381 |         auto [dist, idx, np] = distance_from_lines_extra<SIGNED_DISTANCE>(point);
      |                                ^
/build/source/src/libslic3r/../libslic3r/Algorithm/PathSorting.hpp:29:111: note: in instantiation of function template specialization 'Slic3r::AABBTreeLines::LinesDistancer<Slic3r::Line>::d>
   29 |         if (bbox_point_distance(second_distancer_bbox, line.a) < touch_distance_threshold && second_distancer.distance_from_lines<false>(line.a) < touch_distance_threshold) {
      |                                                                                                               ^
/build/source/src/libslic3r/../libslic3r/Line.hpp:84:15: note: candidate template ignored: could not match 'Eigen::Matrix' against 'Eigen::CwiseUnaryOp'
   84 | inline double distance_to_squared(const L &line, const Vec<Dim<L>, Scalar<L>> &point, Vec<Dim<L>, Scalar<L>> *nearest_point)
      |               ^
/build/source/src/libslic3r/../libslic3r/Line.hpp:116:8: note: candidate function template not viable: requires 2 arguments, but 3 were provided
  116 | double distance_to_squared(const L &line, const Vec<Dim<L>, Scalar<L>> &point)
      |        ^                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.

```
### Steps to reproduce

Try to build package

### Minimal reproducer
```nix

```
### Expected behaviour

Package builds

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.68, NixOS, 27.05 (Axolotl), 27.05.20261217.1e69be9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/pha443h90acp9ffp9qcgy62rn7irffjr-source`

### Notify maintainers

@thorstenweber83 @hesiod @FliegendeWurst

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/607155
